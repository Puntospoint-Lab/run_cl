# RunCl

Generator, Validator, Formatter/deformatter, for Chilean RUN (Rol Único Nacional)

## Prerequisites

- Rails 4+

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'run_cl'
```

> Please note that from rails 4 you need at least v3.0.0 or later.

And then execute:

```bash
$ bundle
```

Or install it yourself as:

```bash
$ gem install run_cl
```

## Usage

At your model:

```ruby
validates :rut, presence: true, uniqueness: true, run: true

def rut=(value)
  super(Run.format(value))
end
```

Where `rut` is the name of the column that stores the RUN.

### Details

By default, this gem do not any validation or changes anything, if you want to format the column:

```ruby
def rut=(value)
  super(Run.format(value))
end
```

If you want to add validations do:

```ruby
validates :rut, run: true
```

This add two validations, run format and run uniqueness. If you want to disable one of them:

```ruby
validates :rut, run: {format: false}
```

Skips run format validation, or:

```ruby
validates :rut, run: {uniqueness: false}
```

That skips run uniqueness validation, or, if you what to temporarily skip both validations:

```ruby
validates :rut, run: true
```

### Assumptions

You are saving the RUN as a `string`, and that is keeping formatted (with dots and dashes).
But, if you prefer storing that value without formatting to your database:

```ruby
def rut=(value)
  super(Run.remove_format(value))
end
```

And remember to update your run validator:

```ruby
validates :rut, run: {formatted: false}
```

### Testing

If you are using factorygirl put this in your factory:

```ruby
FactoryGirl.define do
    factory :user do
    sequence(:rut) { Run.for(:user, :rut) }
    ....
    end
end
```

Where `rut` is the name of the column that stores the RUN.


### Checking run manually

If you want to check a rut:

```ruby
# Full formatted RUN
Run.valid? '11.111.111-1'    # => true

# Without dots
Run.valid? '11111111-1'      # => true

# Without dots and dashes
Run.valid? '111111111'       # => true

# Invalid RUN
Run.valid? '100000000'       # => false
```

Example of valid formats are:

```bash
11.111.111-1     # Full formatted RUN
11111111-1       # Without dots
111111111        # Without dots and dashes

13.601.658-k     # Full formatted RUN
13601658-k       # Without dots
13601658k        # Without dots and dashes

13.601.658-K     # Full formatted RUN
13601658-K       # Without dots
13601658K        # Without dots and dashes
```

If you need to generate a valid RUN:

```ruby
Run.generate
```


If you need to format a RUN:

```ruby
Run.format('111111111')                     # => 11.111.111-1
```

, or remove the verifying digit:

```ruby
Run.format('111111111', digit: false)              # => 11.111.111
```

If you need to remove a RUN format:

```ruby
Run.remove_format('11.111.111-1')           # => 111111111
```

, or remove the verifying digit:

```ruby
Run.remove_format('11.111.111-1', digit: false)    # => 11111111
```

## Client side validation
This gem comes with client side validation support using the gem [client_side_validations](https://github.com/DavyJonesLocker/client_side_validations)

To enable, add the following javascript to your manifest:

```javascript
//= clientsidevalidation.run
```

## Client side formatting
To automaticaly format run inputs, first add the following javascript to your manifest:

```javascript
//= run-formatter
```

Then, add the "run" class to your inputs, For example, if you are using [simple_form](https://github.com/plataformatec/simple_form) gem:

```haml
= f.input :my_run_field, input_html: {class: "rut"}
= f.input_field :my_run_field, class: "rut"
```

## Notes

RunCl uses [semantic versioning](http://semver.org/).

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create new Pull Request

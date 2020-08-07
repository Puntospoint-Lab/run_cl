var RunValidator = RunValidator || {};
(function(RunValidator){
  RunValidator.validFormat = function(rut){
    return /^(\d{1,3})\.{1}\d{3}\.{1}\d{3}-{1}(\d|k|K)$|^\d{7,9}\-{1}(\d|k|K)$|^\d{7,9}(\d|k|K)$/i.test(rut)
  }

  RunValidator.validDigit = function(rut){
    var stripped = rut.replace('.','');
    var digits = rut.split("-");
    var inputVerifyDigit = '';
    if(digits.length == 1){
      inputVerifyDigit = digits[0].charAt(digits[0].length - 1)
      digits[0] = digits[0].substring(0,digits[0].length - 1)
    }
    else{
      inputVerifyDigit = digits[1]
    }
    var coefficient = 2;
    var sum = 0
    for(var i = digits[0].length - 1; i >= 0;  i--)
    {
      sum += digits[0].charAt(i) * coefficient;
      coefficient = (coefficient + 1) % 8
      if(coefficient == 0){
        coefficient = 2
      }
    }
    var verifyDigit = 11 - (sum % 11)
    switch(verifyDigit)
    {
      case 11:
        verifyDigit = "0"
        break;
      case 10:
        verifyDigit = "K"
        break;
      default:
        verifyDigit = verifyDigit.toString();
        break;
    }
    return inputVerifyDigit.toUpperCase() === verifyDigit
  }
})(RunValidator);

// The validator variable is a JSON Object
// The selector variable is a jQuery Object
window.ClientSideValidations.validators.local['run'] = function(element, options) {
  // Your validator code goes in here
  var rut = element.val();
  if(!RunValidator.validFormat(rut) || !RunValidator.validDigit(rut)){
    // When the value fails to pass validation you need to return the error message.
    // It can be derived from validator.message
    return options.message;
  }
}

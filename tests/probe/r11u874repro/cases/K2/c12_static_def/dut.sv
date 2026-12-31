// K2: a static method returns `virtual I` where the file declares I
interface vif;
  logic a;
endinterface
class c;
  static function virtual vif f();
  endfunction
endclass

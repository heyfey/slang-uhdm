interface def_if #(parameter W = 1); logic x; endinterface
class C;
  virtual def_if #(4) v;
endclass
module top;
  def_if i();
  C c;
endmodule

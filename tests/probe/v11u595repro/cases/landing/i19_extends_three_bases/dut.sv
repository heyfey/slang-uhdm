package p;
  interface class Mid; pure virtual function void m(); endclass
  interface class alpha; pure virtual function void a(); endclass
  interface class Zed; pure virtual function void z(); endclass
  interface class all3 extends Mid, alpha, Zed; endclass
  interface class all3r extends Zed, alpha, Mid; endclass
endpackage
module top; p::all3 h; p::all3r h2; endmodule

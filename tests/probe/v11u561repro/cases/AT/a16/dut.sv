// class name same as a module signal elsewhere and a module parameter actual
class B; int s = 2; endclass
class Cx extends B; function new(int v); s = v; endfunction endclass
module top #(parameter int P = 6)();
  logic Cx_sig;
  B o;
  initial o = Cx::new(P);
endmodule

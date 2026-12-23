// macro for the class with its parameters, for the parameter, for a comma list of actuals
`define CP C#(3)
`define W 4
`define ARGS 1, 2
class B; int s = 2; endclass
class C #(int T = 1) extends B; function new(int v, int w = 0); s = T + v + w; endfunction endclass
module top();
  B o, p, q;
  initial begin
    o = `CP::new(1);
    p = C#(`W)::new(2);
    q = C::new(`ARGS);
  end
endmodule

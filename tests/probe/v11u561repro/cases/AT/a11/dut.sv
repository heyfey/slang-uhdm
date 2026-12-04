// generate block, always block, if and for statements
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top #(parameter N = 2)();
  for (genvar i = 0; i < N; i++) begin : g
    B o;
    initial o = C::new(i);
  end
  B q;
  logic clk;
  always @(posedge clk) begin
    if (q == null) q = C::new(1);
    for (int j = 0; j < 2; j++) q = C::new(j);
  end
endmodule

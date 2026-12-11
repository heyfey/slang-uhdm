module top(input logic clk, input logic [3:0] a, output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] f(input logic [3:0] v);
    r1: f = v + 4'd1;
  endfunction
  always_comb begin
    b1: o = a;
    b2: o = f(o);
  end
  always_ff @(posedge clk) begin
    n1: p <= a;
  end
endmodule

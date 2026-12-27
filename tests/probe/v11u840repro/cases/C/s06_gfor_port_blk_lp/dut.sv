module sub (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule
module top (input logic [7:0] b);
  localparam int L = 4;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int L = 2;
    logic [7:0] v;
    sub u (.d((L+1)'(b)), .q(v));
  end
endmodule

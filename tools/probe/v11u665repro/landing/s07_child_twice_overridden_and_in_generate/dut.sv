module ch #(parameter W = 8)(input logic [31:0] a, output logic [31:0] q);
  assign q = {<<W{a}};
endmodule
module top(input logic [31:0] a, output logic [31:0] o [4]);
  ch c0 (.a(a), .q(o[0]));
  ch #(.W(4)) c1 (.a(a), .q(o[1]));
  if (1) begin : g
    ch #(.W(16)) c (.a(a), .q(o[2]));
  end
  for (genvar i = 0; i < 1; i++) begin : l
    ch c (.a(a), .q(o[3]));
  end
endmodule

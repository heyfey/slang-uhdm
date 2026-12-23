module ch (input logic [1:0] a, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g1
    logic fe;
    assign fe = ~a[i];
    assign o[i] = fe;
  end
endmodule
module top (input logic [1:0] a, output logic [1:0] o, output logic p);
  logic fe;
  ch u (.a(a), .o(o));
  assign fe = a[0];
  assign p = fe;
endmodule

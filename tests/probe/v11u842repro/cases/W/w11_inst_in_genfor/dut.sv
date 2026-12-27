module sub(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  assign o = $unsigned(A + b);
endmodule
module top(input logic b, output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub s(.b(b), .o(o[i]));
  end
endmodule

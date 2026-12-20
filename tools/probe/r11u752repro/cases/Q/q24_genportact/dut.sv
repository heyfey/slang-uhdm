package pk;
  parameter logic [3:0] V = 4'h5;
endpackage
module sub(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(output logic [3:0] o);
  if (1) begin : g
    sub u(.i(pk::V), .o(o));
  end
endmodule

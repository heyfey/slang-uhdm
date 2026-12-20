package pk;
  parameter logic [3:0] V = 4'h5;
endpackage
module top import pk::*; (output logic [3:0] o);
  if (1) begin : g
    assign o = V;
  end
endmodule

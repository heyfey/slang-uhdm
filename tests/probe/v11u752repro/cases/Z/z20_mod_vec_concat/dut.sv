package pk;
  parameter logic V = 1'b0;
endpackage
module top(output logic [1:0] m);
  assign m = {pk::V, pk::V};
endmodule

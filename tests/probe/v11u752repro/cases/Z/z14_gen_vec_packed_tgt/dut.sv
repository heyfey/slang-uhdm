package pk;
  parameter logic [3:0] V = 4'h5;
endpackage
module top #(parameter bit H = 1'b0)(output logic [1:0][3:0] m);
  if (!H) begin : g
    assign m = '{default: pk::V};
  end
endmodule

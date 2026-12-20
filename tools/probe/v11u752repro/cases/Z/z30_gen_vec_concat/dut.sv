package pk;
  parameter logic V = 1'b0;
endpackage
module top #(parameter bit H = 1'b0)(output logic [1:0] m);
  if (!H) begin : g
    assign m = {pk::V, pk::V};
  end
endmodule

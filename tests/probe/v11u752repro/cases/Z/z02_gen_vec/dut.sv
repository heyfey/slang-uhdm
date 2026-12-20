package pk;
  parameter logic [7:0] MASK = 8'hA5;
endpackage
module top #(parameter bit H = 1'b0)(output logic [7:0] m);
  if (!H) begin : g
    assign m = pk::MASK;
  end
endmodule

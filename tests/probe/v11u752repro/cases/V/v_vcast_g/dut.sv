package pk;
  
  parameter logic [7:0] P = 8'(3);
endpackage
module top #(parameter bit H = 1'b0)(output logic [7:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

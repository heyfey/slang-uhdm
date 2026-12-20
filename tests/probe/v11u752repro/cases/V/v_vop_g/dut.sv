package pk;
  
  parameter logic [7:0] P = 3 + 4;
endpackage
module top #(parameter bit H = 1'b0)(output logic [7:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

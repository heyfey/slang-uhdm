package pk;
  
  parameter logic [64:0] P = '0;
endpackage
module top #(parameter bit H = 1'b0)(output logic [64:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

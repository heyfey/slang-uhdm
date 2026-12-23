package pk;
  
  parameter logic [199:0] P = '0;
endpackage
module top #(parameter bit H = 1'b0)(output logic [199:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

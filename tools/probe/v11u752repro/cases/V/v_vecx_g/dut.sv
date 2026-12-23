package pk;
  
  parameter logic [3:0] P = 'x;
endpackage
module top #(parameter bit H = 1'b0)(output logic [3:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

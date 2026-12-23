package pk;
  
  parameter logic [3:0] P = 'z;
endpackage
module top #(parameter bit H = 1'b0)(output logic [3:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

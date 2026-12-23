package pk;
  
  parameter logic P = '0;
endpackage
module top #(parameter bit H = 1'b0)(output logic o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

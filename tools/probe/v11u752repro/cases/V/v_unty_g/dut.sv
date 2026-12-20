package pk;
  
  parameter P = 5;
endpackage
module top #(parameter bit H = 1'b0)(output logic [31:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

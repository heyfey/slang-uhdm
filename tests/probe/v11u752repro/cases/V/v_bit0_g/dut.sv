package pk;
  
  parameter bit [3:0] P = '0;
endpackage
module top #(parameter bit H = 1'b0)(output bit [3:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

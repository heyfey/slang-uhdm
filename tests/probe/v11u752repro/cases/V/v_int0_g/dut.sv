package pk;
  
  parameter int P = '0;
endpackage
module top #(parameter bit H = 1'b0)(output int o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule

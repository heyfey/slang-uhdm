package pk;
  localparam [7:0] P = {4'd3, 4'd5};
endpackage
module top();
  localparam D = pk::P;
endmodule

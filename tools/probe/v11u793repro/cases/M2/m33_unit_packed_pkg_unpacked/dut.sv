localparam D = 6;
package pk;
  localparam F = 5;
endpackage
module dut;
  if (1) begin : g
    logic [D-1:0] t [pk::F];
  end
endmodule

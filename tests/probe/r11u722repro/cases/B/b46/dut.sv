interface ifc #(parameter logic [7:0] D = 8'h1) ();
  logic x;
  localparam logic [7:0] L = 8'h3;
  if (1) begin : g
    initial begin
      if (|L) x = 1'b1;
    end
  end
endinterface
module dut;
  ifc #(.D(8'h5)) u ();
endmodule

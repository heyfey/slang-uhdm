module m #(parameter logic [7:0] D = 8'h1) ();
  localparam logic [7:0] L = D;
  initial begin : chk
    chk: assert (|L) else begin
      $error("bad");
    end
  end
endmodule
module dut;
  m #(.D(8'h5)) u ();
endmodule

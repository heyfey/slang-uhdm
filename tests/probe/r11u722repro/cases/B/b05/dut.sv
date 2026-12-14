module m #(parameter logic [7:0] D = 8'h1) ();
  localparam logic [7:0] L = 8'h3;
  if (1) begin : g
    initial begin : chk
      chk: assert (|L) else begin
        $error("bad");
      end
    end
  end
endmodule
module dut;
  m #(.D(8'h5)) u ();
endmodule

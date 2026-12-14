module m #(parameter logic [7:0] D = 8'h1) ();
  if (1) begin : g
    initial begin : chk
      chk: assert (|D) else begin
        $error("bad");
      end
    end
  end
endmodule
module dut;
  m #(.D(8'h5)) u ();
endmodule

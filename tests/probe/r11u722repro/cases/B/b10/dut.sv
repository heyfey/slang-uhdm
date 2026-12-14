module m #(parameter int unsigned D = 1) ();
  if (1) begin : g
    initial begin : chk
      chk: assert (D >= 1) else $error("bad");
    end
  end
endmodule
module dut;
  m #(.D(5)) u ();
endmodule

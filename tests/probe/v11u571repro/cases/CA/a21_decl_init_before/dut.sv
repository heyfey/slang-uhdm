module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    logic [3:0] t = 4'd2;
    f = t;
    casez (k)
      8'b00000001: f = 4'd1;
      8'bz0000000: f = 4'd0;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule

module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [3:0] a, input logic [3:0] b);
    casez ({a, b})
      8'b00000001: f = 4'd1;
      8'bz0000000: f = 4'd0;
      8'b00011111: f = 4'd5;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f(4'b0001, 4'b1111);
endmodule

module sub(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module dut(output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'b00000001: f = 4'd1;
      8'bz0000000: f = 4'd0;
      default:     f = 4'd9;
    endcase
  endfunction
  wire [3:0] w = f(8'b00011111);
  assign o = w;
  sub u(.i(f(8'b00011111)), .o(p));
endmodule

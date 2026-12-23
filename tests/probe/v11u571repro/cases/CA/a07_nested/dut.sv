module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    case (k[0])
      1'b1: casez (k)
              8'bz0000000: f = 4'd0;
              default:     f = 4'd5;
            endcase
      default: f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule

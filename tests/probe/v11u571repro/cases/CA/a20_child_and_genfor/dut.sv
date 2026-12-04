module ch #(parameter int W = 4) (output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'b00000001: f = 4'd1;
      8'bz0000000: f = 4'd0;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
module dut(output logic [3:0] o, output logic [7:0] q);
  ch #(.W(2)) u(.o(o));
  for (genvar i = 0; i < 2; i++) begin : g
    function automatic logic [3:0] f2(input logic [7:0] k);
      casez (k)
        8'b00000001: f2 = 4'd1;
        8'bz0000000: f2 = 4'd0;
        default:     f2 = 4'd9;
      endcase
    endfunction
    assign q[i*4+:4] = f2(8'b00011111);
  end
endmodule

module dut(output logic [3:0] o);
  function automatic integer f(input logic [7:0] k);
    casez (k)
      8'b00000001: f = 1;
      8'bz0000000: f = 0;
      default:     f = 3;
    endcase
  endfunction
  localparam integer P = f(8'b00011111);
  logic [f(8'b00011111):0] r;
  if (f(8'b00011111) == 3) begin : g
    assign o = 4'd3;
  end else begin : h
    assign o = 4'd0;
  end
  assign r = P;
endmodule

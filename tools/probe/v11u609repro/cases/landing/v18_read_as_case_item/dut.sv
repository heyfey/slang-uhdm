module dut (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    e = 3'b0;
    e[0] = v[7];
    case (v[2:0])
      e: r = 3'b1;
      default: r = 3'b0;
    endcase
    return r;
  endfunction
  assign o = f(d);
endmodule

module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    case (f)
      0: return 8; 1: return 16; 2: return 32;
      default: return 0;
    endcase
  endfunction
  localparam int unsigned P = fw(1);
  assign o = P;
endmodule

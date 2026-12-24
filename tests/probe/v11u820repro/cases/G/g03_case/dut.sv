module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  localparam int K = 1;
  case (K)
    1: begin : g
      assign o = f(1);
    end
    default: begin : h
      assign o = 0;
    end
  endcase
endmodule

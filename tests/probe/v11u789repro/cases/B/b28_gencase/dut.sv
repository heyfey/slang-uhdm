// verifier 789 grid B (generate-scope call fold sizing): a generate-case
module m #(parameter int P = 1) (output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  case (P)
    1: begin : g
      assign o[1] = f(5);
    end
    default: begin : h
      assign o[0] = f(6);
    end
  endcase
endmodule

module top(output logic [1:0] o);
  function automatic logic [1:0] f(input logic [1:0] n);
    case (n)
      2'd0: return 2'd0;
      2'd1: return 2'd1;
      default: return 2'd2;
    endcase
  endfunction
  assign o = f(2'd1);
endmodule

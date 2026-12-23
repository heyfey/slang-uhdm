package pk;
  typedef enum logic [2:0] {F32, F64, F16, F8, F16A} fp_format_e;
  typedef struct packed { logic [3:0] m; logic [3:0] n; } c_t;
  function automatic logic [3:0] gw(int unsigned k);
    case (fp_format_e'(k))
      F32: return 4'd1; F64: return 4'd2; F16: return 4'd4;
      F8: return 4'd9; default: return 4'd6;
    endcase
  endfunction
  function automatic int unsigned gi(int unsigned k);
    case (fp_format_e'(k))
      F32: return 32; F64: return 64; F16: return 16;
      F8: return 8; default: return 0;
    endcase
  endfunction
  function automatic logic [7:0] f(int unsigned k);
    automatic logic [7:0] s;
    automatic int i;
    s = '0;
    i = 0;
    while (i < 2) begin
      s[4*i +: 4] = gw(k + i);
      i++;
    end
    return s;
  endfunction
endpackage
module top (output logic [7:0] o);
  localparam logic [7:0] A = pk::f(1);
  assign o = A;
endmodule

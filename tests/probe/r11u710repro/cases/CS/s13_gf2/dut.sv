package pk;
  typedef enum logic [2:0] {F32, F64, F16, F8, F16A} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    case (fmt)
      F32: return 32; F64: return 64; F16: return 16;
      F8: return 8; F16A: return 16; default: return 0;
    endcase
  endfunction
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++)
      s[f] |= fp_width(fp_format_e'(f)) > 16;
    return s;
  endfunction
endpackage
module top (output logic [4:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [4:0] X = pk::sum(i + 64);
    assign o[i] = X;
  end
endmodule

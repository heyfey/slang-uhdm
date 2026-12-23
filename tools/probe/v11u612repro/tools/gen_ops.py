import os, sys
out = sys.argv[1]
T = """module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = %s;
  assign o = P;
endmodule
"""
ops = {
 # unary
 'u_plus':'+A','u_minus':'-A','u_not':'!A','u_bneg':'~A','u_and':'&A','u_nand':'~&A',
 'u_or':'|A','u_nor':'~|A','u_xor':'^A','u_xnor1':'~^A','u_xnor2':'^~A',
 # arith
 'b_add':'A + B','b_sub':'A - B','b_mul':'A * B','b_div':'A / B','b_mod':'A % B','b_pow':'A ** B',
 'b_shl':'A << B','b_shr':'A >> B','b_ashl':'A <<< B','b_ashr':'A >>> B',
 'b_lt':'A < B','b_le':'A <= B','b_gt':'A > B','b_ge':'A >= B',
 'b_eq':'A == B','b_ne':'A != B','b_ceq':'A === B','b_cne':'A !== B','b_weq':'A ==? B','b_wne':'A !=? B',
 'b_band':'A & B','b_bor':'A | B','b_bxor':'A ^ B','b_bxnor1':'A ~^ B','b_bxnor2':'A ^~ B',
 'b_land':'A && B','b_lor':'A || B','b_imp':'A -> B','b_iff':'A <-> B',
 'c_tern':'A ? B : 1','c_inside':'A inside {B, 5}','c_inside_rng':'A inside {[1:B]}',
 'c_concat':"{A[3:0], B[3:0]}",'c_repl':"{2{B[3:0]}}",'c_stream':"{<<8{A}}",
 'c_cast_int':"int'(A)",'c_cast_8':"8'(A)",'c_cast_signed':"signed'(A)",'c_cast_uns':"unsigned'(A)",
 's_clog2':'$clog2(A)','s_bits':'$bits(A)','s_signed':'$signed(A)','s_unsigned':'$unsigned(A)',
 's_countones':'$countones(A)','s_onehot':'$onehot(A)','s_isunknown':'$isunknown(A)',
 'c_mtm':'(A:B:A)',
 # the kept operators wrapped in each form
 'w_neg_imp':'-(A -> B)','w_not_ceq':'!(A === B)','w_cast_imp':"int'(A -> B)",'w_cast8_ceq':"8'(A === B)",
 'w_clog2_imp':'$clog2((A -> B) + 4)','w_bits_ceq':'$bits(A === B)','w_bits_imp':'$bits(A -> B)',
 'w_signed_iff':'$signed(A <-> B)','w_concat_imp':'{31\'d0, A -> B}','w_repl_ceq':'{2{A === B}}',
 'w_inside_imp':'(A -> B) inside {1}','w_inside_rhs':'A inside {B === 3, 5}',
 'w_tern_then':'A ? (A -> B) : 2','w_tern_else':'B ? 2 : (A -> B)','w_tern_cond':'(A -> B) ? 1 : 2',
 'w_land_imp':'(A -> B) && 1','w_mul_ceq':'(A === B) * 7','w_shl_wne':'(A !=? B) << 2',
 'w_lt_iff':'(A <-> B) < 2','w_bxnor_imp':'(A -> B) ^~ 1',
 'w_mtm_imp':'(A -> B : 1 : 0)', 'w_size_ceq':'$size({A === B, 1\'b0})',
 'w_cnt_imp':'$countones({A -> B, 1\'b1})',
}
for n, e in ops.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(T % e)

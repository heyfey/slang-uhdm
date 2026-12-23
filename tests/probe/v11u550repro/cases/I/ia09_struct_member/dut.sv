// v11u550 I/ia09_struct_member
module dut(input logic [7:0] s, input logic d, output logic [7:0] o);
  typedef struct packed { logic [7:0] f; logic [7:0] g; } st_t;
  st_t st;
  always_comb begin
    st = '0;
    st.f[s[0 +: 3]] = d;
  end
  assign o = st.f;
endmodule

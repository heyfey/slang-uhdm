package pk;
  typedef struct packed { logic [3:0] m; logic [3:0] n; } c_t;
  function automatic int unsigned w(int unsigned i);
    return i + 1;
  endfunction
  function automatic logic [1:0] two(int unsigned i);
    return i[1:0];
  endfunction
  function automatic logic [7:0] part(int unsigned k);
    automatic logic [7:0] s;
    s = '0;
    s[3:0] = w(k);
    for (int unsigned i = 0; i < 2; i++) s[4 + 2*i +: 2] = two(i + k);
    return s;
  endfunction
  function automatic c_t memb(int unsigned k);
    automatic c_t c;
    c = '0;
    for (int i = 0; i < 4; i++) c.m[i] = (w(i) > k);
    c.n = w(k);
    return c;
  endfunction
  function automatic logic [7:0] comp(int unsigned k);
    automatic logic [7:0] s;
    s = 8'h0f;
    for (int i = 0; i < 8; i++) begin
      s[i] ^= (w(i) > k);
    end
    s[7:4] += w(k);
    s[3:0] &= w(k + 2);
    return s;
  endfunction
  function automatic int cnt(int unsigned k);
    automatic int n;
    automatic logic [3:0] res;
    n = 0;
    res = '0;
    for (int i = 0; i < 4; i++) begin
      res[i] = (w(i) > k);
      n += res[i];
    end
    return n;
  endfunction
  function automatic logic [3:0] inner(int unsigned k);
    automatic logic [3:0] res;
    res = '0;
    for (int i = 0; i < 4; i++) res[i] = (w(i) > k);
    return res;
  endfunction
  function automatic logic [3:0] outer(int unsigned k);
    automatic logic [3:0] res;
    automatic logic [3:0] t;
    res = 4'b0101;
    for (int j = 0; j < 4; j++) begin
      t = inner(j);
      res[j] ^= (t == 4'd0);
    end
    return res;
  endfunction
endpackage
module top (output logic [7:0] o0, o1, output pk::c_t o2, output int o3, output logic [3:0] o4, o5);
  localparam logic [7:0] A = pk::part(1);
  localparam logic [7:0] B = pk::comp(2);
  localparam pk::c_t C = pk::memb(1);
  localparam int D = pk::cnt(1);
  localparam logic [3:0] E = pk::outer(2);
  function automatic logic [3:0] own(int unsigned k);
    automatic logic [3:0] s;
    s = '0;
    for (int i = 0; i < 4; i++) s[i] = (pk::w(i) > k);
    return s;
  endfunction
  localparam logic [3:0] F = own(1);
  assign o0 = A;
  assign o1 = B;
  assign o2 = C;
  assign o3 = D;
  assign o4 = E;
  assign o5 = F;
endmodule

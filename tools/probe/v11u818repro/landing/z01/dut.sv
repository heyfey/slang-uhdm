package pk;
  typedef int arr_t [4];
  function automatic int sum(int i, arr_t vals);
    int s = i;
    foreach (vals[i]) s += vals[i];
    return s;
  endfunction
  task automatic fill(output arr_t vals, input int seed);
    int k = seed;
    foreach (vals[k]) vals[k] = k + seed;
  endtask
  function automatic int grid(int r, int m [2][3]);
    int c = 0;
    int s = 0;
    foreach (m[r, c]) s += m[r][c] * (r + 1);
    return s + c;
  endfunction
endpackage
module leaf #(parameter int N = 3) (input logic [7:0] d, output logic [7:0] o);
  logic [7:0] vals [N];
  logic [3:0] bits;
  function automatic logic [7:0] fold(logic [7:0] seed);
    logic [7:0] vals [2];
    logic [7:0] s = seed;
    vals[0] = seed;
    vals[1] = ~seed;
    foreach (vals[i]) s ^= vals[i];
    return s;
  endfunction
  function automatic logic ones(logic [1:0] seed);
    logic [1:0] bits = seed;
    logic r = 1'b1;
    foreach (bits[b]) r &= bits[b];
    return r;
  endfunction
  always_comb begin
    foreach (vals[i]) vals[i] = d + 8'(i);
  end
  assign bits = d[3:0];
  assign o = fold(vals[0]) + 8'(ones(bits[1:0]));
endmodule
interface bus_if;
  int vals [3];
  task automatic clear();
    int vals [2];
    foreach (vals[n]) vals[n] = 0;
  endtask
endinterface
module y01 (input logic [7:0] d, output logic [7:0] o0, o1);
  import pk::*;
  bus_if bi ();
  leaf u0 (d, o0);
  leaf #(2) u1 (d, o1);
  int t [4];
  initial begin
    fill(t, 3);
    $display("%0d %0d", sum(1, t), bi.vals[0]);
  end
endmodule

// pass 573 verifier m02: tests/probe/r10rgg6repro/cells/r2_rggen with f3's loop bound written 4 instead of the module parameter N (the strict line residue goes)
module m #(
  parameter int WIDTH = 2,
  parameter int N = 4
)(
  input   logic [N-1:0][WIDTH-1:0]  i_data,
  output  logic [WIDTH-1:0]         o_result
);
  function automatic bit [N-1:0][15:0] f1(int n);
    bit [N-1:0][15:0] list;
    int               list_index;
    bit [15:0]        current_n;
    bit [15:0]        half_n;

    list        = '0;
    list_index  = 0;
    current_n   = 16'(n);
    while (current_n > 0) begin
      half_n  = current_n / 2;
      if ((current_n > 4) && (half_n <= 4)) begin
        list[list_index]  = half_n;
      end
      else if (current_n >= 4) begin
        list[list_index]  = 4;
      end
      else begin
        list[list_index]  = current_n;
      end

      current_n   -= list[list_index];
      list_index  += 1;
    end

    return list;
  endfunction

  function automatic bit [N-1:0][15:0] f2(bit [N-1:0][15:0] a2);
    bit [N-1:0][15:0] list;
    for (int i = 0;i < N;++i) list[i] = a2[i] + 16'(i);
    return list;
  endfunction

  function automatic bit [N-1:0][15:0] g2(bit [N-1:0][15:0] b2);
    bit [N-1:0][15:0] list;
    for (int i = 0;i < N;++i) list[i] = b2[i] + 16'd7;
    return list;
  endfunction

  function automatic int f3(bit [N-1:0][15:0] a3);
    int next_n;
    next_n = 0;
    for (int i = 0;i < 4;++i) next_n += ((a3[i] != 0) ? 1 : 0);
    return next_n;
  endfunction

  function automatic int h1(bit [15:0] narrow_v);
    return int'(narrow_v) + 1;
  endfunction

  localparam  bit [N-1:0][15:0] P1 = f1(N);
  localparam  bit [N-1:0][15:0] P2 = f2(P1);
  localparam  int               P3 = f3(P1);

  logic [P3-1:0][WIDTH-1:0] next_data;

  always_comb begin
    for (int i = 0;i < P3;++i) begin
      next_data[i]  = i_data[0];
    end
  end

  always_comb begin
    o_result = next_data[0];
  end
endmodule

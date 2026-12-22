package pk;
  function automatic int sel(int n);
    if (n > 3) return 40;
    else if (n > 1) return 20;
    else return 10;
  endfunction
  function automatic int pick(int k);
    case (k)
      0: return 5;
      1, 2: return 6;
      default: return 9;
    endcase
  endfunction
endpackage
module dut (output logic [7:0] o [8]);
  import pk::*;
  function automatic int two(int a, int b);
    int t;
    t = a + b;
    if (a == 1) begin
      if (b == 2) return 12;
      return 11;
    end
    return 3;
  endfunction
  function automatic int after(int a);
    if (a > 0) begin
    end
    return 77;
  endfunction
  localparam int LP = sel(5);
  assign o[0] = sel(2);
  assign o[1] = sel(0);
  assign o[2] = pick(0);
  assign o[3] = pick(2);
  assign o[4] = two(1, 2);
  assign o[5] = two(1, 3);
  assign o[6] = after(1);
  if (1) begin : g
    logic [7:0] w;
    assign w = pick(1);
    assign o[7] = LP;
  end
endmodule

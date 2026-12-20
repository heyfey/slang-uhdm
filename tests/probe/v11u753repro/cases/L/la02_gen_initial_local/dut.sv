module top;
  for (genvar i = 0; i < 3; i++) begin : g
    int r;
    initial begin
      int a[$][2];
      a.push_back('{i, i});
      r = a.size();
    end
  end
endmodule

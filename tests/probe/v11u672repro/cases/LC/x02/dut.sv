typedef enum logic [1:0] {A, B, C} e_t;
module top(input e_t e, output logic o, output logic [1:0] p, output logic q);
  int qu [$];
  string s;
  initial begin
    qu.push_back(3);
    s = "abc";
    o = qu.size[0];
    p = s.len[1:0];
    q = e.next[0];
  end
endmodule

class Solution {
public:
    ListNode* addTwoNumbers(ListNode* l1, ListNode* l2) {
        ListNode* result = l1; // Reuse l1 to store the result
        ListNode* prev = nullptr;
        int carry = 0;

        // Traverse both lists
        while (l1 != nullptr || l2 != nullptr || carry != 0) {
            int sum = carry;

            if (l1 != nullptr) {
                sum += l1->val;
            } else {
                l1 = new ListNode(0);
                prev->next = l1;
            }

            if (l2 != nullptr) {
                sum += l2->val;
                l2 = l2->next;
            }

            carry = sum / 10;
            l1->val = sum % 10;

            // Move to the next node
            prev = l1;
            l1 = l1->next;
        }

        return result;
    }
};
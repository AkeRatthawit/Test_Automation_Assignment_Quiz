def simpleCipher(encrypted, k):
    alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    decrypted = ""

    for ch in encrypted:
        old_index = alphabet.index(ch)
        new_index = (old_index - k) % 26
        decrypted += alphabet[new_index]

    return decrypted

print(simpleCipher("VTAOG", 2))

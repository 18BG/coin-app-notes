# Give users access to a folder only to authenticated users

This policy gives users access to a folder (e.g private) only if they are authenticated

        CREATE POLICY "policy_name"
        ON storage.objects FOR {operation} {USING | WITH CHECK} (
            -- restrict bucket
            bucket_id = {bucket_name}
            AND (storage.foldername(name))[1] = 'private'
            AND (select auth.role()) = 'authenticated'
        );

# Give users access to only their own top level folder named as uid

For example a user with id d7bed83c-44a0-4a4f-925f-efc384ea1e50 will be able to access anything under the folder d7bed83c-44a0-4a4f-925f-efc384ea1e50/

        CREATE POLICY "policy_name"
        ON storage.objects FOR {operation} {USING | WITH CHECK} (
            -- restrict bucket
            bucket_id = {bucket_name}
            and (select auth.uid()::text) = (storage.foldername(name))[1]
        );

AND (select auth.uid()::text) = (storage.foldername(name))[1]

# combinated policy for authenticated users and acces their own file

bucket_id = 'kyc-selfies' AND (storage.foldername(name))[1] = 'private' AND auth.role() = 'authenticated' AND (select auth.uid()::text) = (storage.foldername(name))[1]
